import SceneKit
import UIKit

/// Soft HT SoftFlexBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlexBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHSBlooms(on: root)
        addCHSStems(on: root)
        addCHSLeaves(on: root)
        addCHSBees(on: root)
        addCHSDew(on: root)
        addCHSGrass(on: root)
        addCHSButterfly(on: root)
        addCHSStone(on: root)
        addCHSSoil(on: root)
        addCHSCloth(on: root)
        addCHSBase(on: root)
        addCHSShadow(on: root)
        polishSoftFlexBootMossCrestMaterials(on: root)
    }

    private static func addCHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlexBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHSStems(on root: SCNNode) {
        if root.childNode(withName: "htCHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlexBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlexBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHSBees(on root: SCNNode) {
        if root.childNode(withName: "htCHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlexBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHSDew(on root: SCNNode) {
        if root.childNode(withName: "htCHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlexBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlexBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlexBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHSStone(on root: SCNNode) {
        if root.childNode(withName: "htCHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlexBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlexBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlexBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHSBase(on root: SCNNode) {
        if root.childNode(withName: "htCHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlexBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlexBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlexBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
