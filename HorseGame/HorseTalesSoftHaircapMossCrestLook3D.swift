import SceneKit
import UIKit

/// Soft HT SoftHaircapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHaircapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHakBlooms(on: root)
        addHakStems(on: root)
        addHakLeaves(on: root)
        addHakBees(on: root)
        addHakDew(on: root)
        addHakGrass(on: root)
        addHakButterfly(on: root)
        addHakStone(on: root)
        addHakSoil(on: root)
        addHakCloth(on: root)
        addHakBase(on: root)
        addHakShadow(on: root)
        polishSoftHaircapMossCrestMaterials(on: root)
    }

    private static func addHakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHaircapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHakStems(on root: SCNNode) {
        if root.childNode(withName: "htHakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHaircapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHaircapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHakBees(on root: SCNNode) {
        if root.childNode(withName: "htHakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHaircapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHakDew(on root: SCNNode) {
        if root.childNode(withName: "htHakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHaircapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHakGrass(on root: SCNNode) {
        if root.childNode(withName: "htHakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHaircapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHaircapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHakStone(on root: SCNNode) {
        if root.childNode(withName: "htHakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHaircapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHakSoil(on root: SCNNode) {
        if root.childNode(withName: "htHakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHaircapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHakCloth(on root: SCNNode) {
        if root.childNode(withName: "htHakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHaircapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHakBase(on root: SCNNode) {
        if root.childNode(withName: "htHakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHaircapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHakShadow(on root: SCNNode) {
        if root.childNode(withName: "htHakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHakShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHaircapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHaircapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
