import SceneKit
import UIKit

/// Soft HT SoftFirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBaqBlooms(on: root)
        addBaqStems(on: root)
        addBaqLeaves(on: root)
        addBaqBees(on: root)
        addBaqDew(on: root)
        addBaqGrass(on: root)
        addBaqButterfly(on: root)
        addBaqStone(on: root)
        addBaqSoil(on: root)
        addBaqCloth(on: root)
        addBaqBase(on: root)
        addBaqShadow(on: root)
        polishSoftFirMossCrestMaterials(on: root)
    }

    private static func addBaqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBaqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaqStems(on root: SCNNode) {
        if root.childNode(withName: "htBaqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBaqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBaqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBaqBees(on root: SCNNode) {
        if root.childNode(withName: "htBaqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaqDew(on root: SCNNode) {
        if root.childNode(withName: "htBaqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBaqGrass(on root: SCNNode) {
        if root.childNode(withName: "htBaqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBaqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBaqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaqStone(on root: SCNNode) {
        if root.childNode(withName: "htBaqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBaqSoil(on root: SCNNode) {
        if root.childNode(withName: "htBaqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaqCloth(on root: SCNNode) {
        if root.childNode(withName: "htBaqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaqBase(on root: SCNNode) {
        if root.childNode(withName: "htBaqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaqShadow(on root: SCNNode) {
        if root.childNode(withName: "htBaqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
