import SceneKit
import UIKit

/// Soft HT PeonyBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPeonyBushLook3D {

    static func applyAll(on root: SCNNode) {
        addPeoBlooms(on: root)
        addPeoStems(on: root)
        addPeoLeaves(on: root)
        addPeoBees(on: root)
        addPeoDew(on: root)
        addPeoGrass(on: root)
        addPeoButterfly(on: root)
        addPeoStone(on: root)
        addPeoSoil(on: root)
        addPeoCloth(on: root)
        addPeoBase(on: root)
        addPeoShadow(on: root)
        polishPeonyBushMaterials(on: root)
    }

    private static func addPeoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPeoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.peonyBushBloom(index: i)
            b.position = SCNVector3(p.x + 1.5 + Float(i % 4) * 0.12, 0.2, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeoStems(on root: SCNNode) {
        if root.childNode(withName: "htPeoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.peonyBushStem(index: i)
            s.position = SCNVector3(p.x + 1.5 + Float(i % 4) * 0.12, 0.1, p.z + -0.3 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPeoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPeoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.peonyBushLeaf(index: i)
            l.position = SCNVector3(p.x + 1.45 + Float(i) * 0.12, 0.08, p.z + -0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPeoBees(on root: SCNNode) {
        if root.childNode(withName: "htPeoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.peonyBushBee(index: i)
            b.position = SCNVector3(p.x + 1.6 + Float(i) * 0.12, 0.35, p.z + -0.19999999999999998)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeoDew(on root: SCNNode) {
        if root.childNode(withName: "htPeoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.peonyBushDew(index: i)
            d.position = SCNVector3(p.x + 1.55 + Float(i) * 0.08, 0.18, p.z + -0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPeoGrass(on root: SCNNode) {
        if root.childNode(withName: "htPeoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.peonyBushGrass(index: i)
            g.position = SCNVector3(p.x + 1.4 + Float(i) * 0.1, 0.1, p.z + -0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPeoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPeoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.peonyBushButterfly(index: i)
            b.position = SCNVector3(p.x + 1.65 + Float(i) * 0.2, 0.4, p.z + -0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeoStone(on root: SCNNode) {
        if root.childNode(withName: "htPeoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.peonyBushStone(index: i)
            s.position = SCNVector3(p.x + 1.35 + Float(i) * 0.18, 0.05, p.z + -0.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPeoSoil(on root: SCNNode) {
        if root.childNode(withName: "htPeoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.peonyBushSoil()
        s.position = SCNVector3(p.x + 1.65, 0.03, p.z + -0.25)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addPeoCloth(on root: SCNNode) {
        if root.childNode(withName: "htPeoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.peonyBushCloth()
        c.position = SCNVector3(p.x + 1.65, 0.04, p.z + -0.25)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPeoBase(on root: SCNNode) {
        if root.childNode(withName: "htPeoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.peonyBushBase()
        b.position = SCNVector3(p.x + 1.65, 0.01, p.z + -0.25)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPeoShadow(on root: SCNNode) {
        if root.childNode(withName: "htPeoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeoShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.peonyBushShadow()
        sh.position = SCNVector3(p.x + 1.65, 0.005, p.z + -0.25)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPeonyBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
