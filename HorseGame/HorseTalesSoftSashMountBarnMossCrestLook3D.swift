import SceneKit
import UIKit

/// Soft HT SoftSashMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITRBlooms(on: root)
        addITRStems(on: root)
        addITRLeaves(on: root)
        addITRBees(on: root)
        addITRDew(on: root)
        addITRGrass(on: root)
        addITRButterfly(on: root)
        addITRStone(on: root)
        addITRSoil(on: root)
        addITRCloth(on: root)
        addITRBase(on: root)
        addITRShadow(on: root)
        polishSoftSashMountBarnMossCrestMaterials(on: root)
    }

    private static func addITRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITRStems(on root: SCNNode) {
        if root.childNode(withName: "htITRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITRBees(on root: SCNNode) {
        if root.childNode(withName: "htITRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITRDew(on root: SCNNode) {
        if root.childNode(withName: "htITRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITRGrass(on root: SCNNode) {
        if root.childNode(withName: "htITRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITRStone(on root: SCNNode) {
        if root.childNode(withName: "htITRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITRSoil(on root: SCNNode) {
        if root.childNode(withName: "htITRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITRCloth(on root: SCNNode) {
        if root.childNode(withName: "htITRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITRBase(on root: SCNNode) {
        if root.childNode(withName: "htITRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITRShadow(on root: SCNNode) {
        if root.childNode(withName: "htITRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
