import SceneKit
import UIKit

/// Soft HT SoftMeshGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeshGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWXBlooms(on: root)
        addFWXStems(on: root)
        addFWXLeaves(on: root)
        addFWXBees(on: root)
        addFWXDew(on: root)
        addFWXGrass(on: root)
        addFWXButterfly(on: root)
        addFWXStone(on: root)
        addFWXSoil(on: root)
        addFWXCloth(on: root)
        addFWXBase(on: root)
        addFWXShadow(on: root)
        polishSoftMeshGateBarnMossCrestMaterials(on: root)
    }

    private static func addFWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeshGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWXStems(on root: SCNNode) {
        if root.childNode(withName: "htFWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeshGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeshGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWXBees(on root: SCNNode) {
        if root.childNode(withName: "htFWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeshGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWXDew(on root: SCNNode) {
        if root.childNode(withName: "htFWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeshGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeshGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeshGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWXStone(on root: SCNNode) {
        if root.childNode(withName: "htFWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeshGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMeshGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMeshGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWXBase(on root: SCNNode) {
        if root.childNode(withName: "htFWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMeshGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMeshGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeshGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
