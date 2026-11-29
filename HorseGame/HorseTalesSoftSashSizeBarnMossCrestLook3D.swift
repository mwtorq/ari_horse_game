import SceneKit
import UIKit

/// Soft HT SoftSashSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITABlooms(on: root)
        addITAStems(on: root)
        addITALeaves(on: root)
        addITABees(on: root)
        addITADew(on: root)
        addITAGrass(on: root)
        addITAButterfly(on: root)
        addITAStone(on: root)
        addITASoil(on: root)
        addITACloth(on: root)
        addITABase(on: root)
        addITAShadow(on: root)
        polishSoftSashSizeBarnMossCrestMaterials(on: root)
    }

    private static func addITABlooms(on root: SCNNode) {
        if root.childNode(withName: "htITABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITAStems(on root: SCNNode) {
        if root.childNode(withName: "htITAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITALeaves(on root: SCNNode) {
        if root.childNode(withName: "htITALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITABees(on root: SCNNode) {
        if root.childNode(withName: "htITABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITADew(on root: SCNNode) {
        if root.childNode(withName: "htITADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITAGrass(on root: SCNNode) {
        if root.childNode(withName: "htITAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITAStone(on root: SCNNode) {
        if root.childNode(withName: "htITAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITASoil(on root: SCNNode) {
        if root.childNode(withName: "htITASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITACloth(on root: SCNNode) {
        if root.childNode(withName: "htITACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITABase(on root: SCNNode) {
        if root.childNode(withName: "htITABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITAShadow(on root: SCNNode) {
        if root.childNode(withName: "htITAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
