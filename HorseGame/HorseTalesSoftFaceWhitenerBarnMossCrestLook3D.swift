import SceneKit
import UIKit

/// Soft HT SoftFaceWhitenerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaceWhitenerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSXBlooms(on: root)
        addFSXStems(on: root)
        addFSXLeaves(on: root)
        addFSXBees(on: root)
        addFSXDew(on: root)
        addFSXGrass(on: root)
        addFSXButterfly(on: root)
        addFSXStone(on: root)
        addFSXSoil(on: root)
        addFSXCloth(on: root)
        addFSXBase(on: root)
        addFSXShadow(on: root)
        polishSoftFaceWhitenerBarnMossCrestMaterials(on: root)
    }

    private static func addFSXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaceWhitenerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSXStems(on root: SCNNode) {
        if root.childNode(withName: "htFSXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaceWhitenerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaceWhitenerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSXBees(on root: SCNNode) {
        if root.childNode(withName: "htFSXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaceWhitenerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSXDew(on root: SCNNode) {
        if root.childNode(withName: "htFSXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaceWhitenerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaceWhitenerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaceWhitenerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSXStone(on root: SCNNode) {
        if root.childNode(withName: "htFSXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaceWhitenerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFaceWhitenerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFaceWhitenerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSXBase(on root: SCNNode) {
        if root.childNode(withName: "htFSXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFaceWhitenerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFaceWhitenerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaceWhitenerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
