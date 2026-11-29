import SceneKit
import UIKit

/// Soft HT SoftBufferToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBufferToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCVBlooms(on: root)
        addCCVStems(on: root)
        addCCVLeaves(on: root)
        addCCVBees(on: root)
        addCCVDew(on: root)
        addCCVGrass(on: root)
        addCCVButterfly(on: root)
        addCCVStone(on: root)
        addCCVSoil(on: root)
        addCCVCloth(on: root)
        addCCVBase(on: root)
        addCCVShadow(on: root)
        polishSoftBufferToolMossCrestMaterials(on: root)
    }

    private static func addCCVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBufferToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCVStems(on root: SCNNode) {
        if root.childNode(withName: "htCCVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBufferToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBufferToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCVBees(on root: SCNNode) {
        if root.childNode(withName: "htCCVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBufferToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCVDew(on root: SCNNode) {
        if root.childNode(withName: "htCCVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBufferToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBufferToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBufferToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCVStone(on root: SCNNode) {
        if root.childNode(withName: "htCCVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBufferToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBufferToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBufferToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCVBase(on root: SCNNode) {
        if root.childNode(withName: "htCCVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBufferToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBufferToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBufferToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
