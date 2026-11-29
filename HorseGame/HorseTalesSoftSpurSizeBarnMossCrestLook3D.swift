import SceneKit
import UIKit

/// Soft HT SoftSpurSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBXBlooms(on: root)
        addIBXStems(on: root)
        addIBXLeaves(on: root)
        addIBXBees(on: root)
        addIBXDew(on: root)
        addIBXGrass(on: root)
        addIBXButterfly(on: root)
        addIBXStone(on: root)
        addIBXSoil(on: root)
        addIBXCloth(on: root)
        addIBXBase(on: root)
        addIBXShadow(on: root)
        polishSoftSpurSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBXStems(on root: SCNNode) {
        if root.childNode(withName: "htIBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBXBees(on root: SCNNode) {
        if root.childNode(withName: "htIBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBXDew(on root: SCNNode) {
        if root.childNode(withName: "htIBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBXStone(on root: SCNNode) {
        if root.childNode(withName: "htIBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBXBase(on root: SCNNode) {
        if root.childNode(withName: "htIBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
