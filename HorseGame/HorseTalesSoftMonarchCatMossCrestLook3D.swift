import SceneKit
import UIKit

/// Soft HT SoftMonarchCatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonarchCatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQvmBlooms(on: root)
        addQvmStems(on: root)
        addQvmLeaves(on: root)
        addQvmBees(on: root)
        addQvmDew(on: root)
        addQvmGrass(on: root)
        addQvmButterfly(on: root)
        addQvmStone(on: root)
        addQvmSoil(on: root)
        addQvmCloth(on: root)
        addQvmBase(on: root)
        addQvmShadow(on: root)
        polishSoftMonarchCatMossCrestMaterials(on: root)
    }

    private static func addQvmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQvmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonarchCatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQvmStems(on root: SCNNode) {
        if root.childNode(withName: "htQvmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonarchCatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQvmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQvmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonarchCatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQvmBees(on root: SCNNode) {
        if root.childNode(withName: "htQvmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonarchCatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQvmDew(on root: SCNNode) {
        if root.childNode(withName: "htQvmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonarchCatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQvmGrass(on root: SCNNode) {
        if root.childNode(withName: "htQvmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonarchCatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQvmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQvmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonarchCatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQvmStone(on root: SCNNode) {
        if root.childNode(withName: "htQvmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonarchCatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQvmSoil(on root: SCNNode) {
        if root.childNode(withName: "htQvmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMonarchCatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQvmCloth(on root: SCNNode) {
        if root.childNode(withName: "htQvmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMonarchCatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQvmBase(on root: SCNNode) {
        if root.childNode(withName: "htQvmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMonarchCatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQvmShadow(on root: SCNNode) {
        if root.childNode(withName: "htQvmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQvmShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMonarchCatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonarchCatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
