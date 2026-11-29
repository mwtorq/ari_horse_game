import SceneKit
import UIKit

/// Soft HT SoftTubeClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRLBlooms(on: root)
        addJRLStems(on: root)
        addJRLLeaves(on: root)
        addJRLBees(on: root)
        addJRLDew(on: root)
        addJRLGrass(on: root)
        addJRLButterfly(on: root)
        addJRLStone(on: root)
        addJRLSoil(on: root)
        addJRLCloth(on: root)
        addJRLBase(on: root)
        addJRLShadow(on: root)
        polishSoftTubeClothMossCrestMaterials(on: root)
    }

    private static func addJRLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRLStems(on root: SCNNode) {
        if root.childNode(withName: "htJRLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRLBees(on root: SCNNode) {
        if root.childNode(withName: "htJRLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRLDew(on root: SCNNode) {
        if root.childNode(withName: "htJRLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRLStone(on root: SCNNode) {
        if root.childNode(withName: "htJRLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRLBase(on root: SCNNode) {
        if root.childNode(withName: "htJRLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
