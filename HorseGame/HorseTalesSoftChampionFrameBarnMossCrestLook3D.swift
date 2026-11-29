import SceneKit
import UIKit

/// Soft HT SoftChampionFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCDBlooms(on: root)
        addJCDStems(on: root)
        addJCDLeaves(on: root)
        addJCDBees(on: root)
        addJCDDew(on: root)
        addJCDGrass(on: root)
        addJCDButterfly(on: root)
        addJCDStone(on: root)
        addJCDSoil(on: root)
        addJCDCloth(on: root)
        addJCDBase(on: root)
        addJCDShadow(on: root)
        polishSoftChampionFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJCDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCDStems(on root: SCNNode) {
        if root.childNode(withName: "htJCDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCDBees(on root: SCNNode) {
        if root.childNode(withName: "htJCDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCDDew(on root: SCNNode) {
        if root.childNode(withName: "htJCDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCDStone(on root: SCNNode) {
        if root.childNode(withName: "htJCDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCDBase(on root: SCNNode) {
        if root.childNode(withName: "htJCDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
