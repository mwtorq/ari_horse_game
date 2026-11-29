import SceneKit
import UIKit

/// Soft HT SoftChampionClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBLBlooms(on: root)
        addJBLStems(on: root)
        addJBLLeaves(on: root)
        addJBLBees(on: root)
        addJBLDew(on: root)
        addJBLGrass(on: root)
        addJBLButterfly(on: root)
        addJBLStone(on: root)
        addJBLSoil(on: root)
        addJBLCloth(on: root)
        addJBLBase(on: root)
        addJBLShadow(on: root)
        polishSoftChampionClothMossCrestMaterials(on: root)
    }

    private static func addJBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBLStems(on root: SCNNode) {
        if root.childNode(withName: "htJBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBLBees(on root: SCNNode) {
        if root.childNode(withName: "htJBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBLDew(on root: SCNNode) {
        if root.childNode(withName: "htJBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBLStone(on root: SCNNode) {
        if root.childNode(withName: "htJBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBLBase(on root: SCNNode) {
        if root.childNode(withName: "htJBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
