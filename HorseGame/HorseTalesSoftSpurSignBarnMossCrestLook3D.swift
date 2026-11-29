import SceneKit
import UIKit

/// Soft HT SoftSpurSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICBBlooms(on: root)
        addICBStems(on: root)
        addICBLeaves(on: root)
        addICBBees(on: root)
        addICBDew(on: root)
        addICBGrass(on: root)
        addICBButterfly(on: root)
        addICBStone(on: root)
        addICBSoil(on: root)
        addICBCloth(on: root)
        addICBBase(on: root)
        addICBShadow(on: root)
        polishSoftSpurSignBarnMossCrestMaterials(on: root)
    }

    private static func addICBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICBStems(on root: SCNNode) {
        if root.childNode(withName: "htICBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICBBees(on root: SCNNode) {
        if root.childNode(withName: "htICBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICBDew(on root: SCNNode) {
        if root.childNode(withName: "htICBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICBGrass(on root: SCNNode) {
        if root.childNode(withName: "htICBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICBStone(on root: SCNNode) {
        if root.childNode(withName: "htICBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICBSoil(on root: SCNNode) {
        if root.childNode(withName: "htICBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICBCloth(on root: SCNNode) {
        if root.childNode(withName: "htICBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICBBase(on root: SCNNode) {
        if root.childNode(withName: "htICBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICBShadow(on root: SCNNode) {
        if root.childNode(withName: "htICBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
