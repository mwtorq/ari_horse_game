import SceneKit
import UIKit

/// Soft HT SoftBootTallBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootTallBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFCBlooms(on: root)
        addIFCStems(on: root)
        addIFCLeaves(on: root)
        addIFCBees(on: root)
        addIFCDew(on: root)
        addIFCGrass(on: root)
        addIFCButterfly(on: root)
        addIFCStone(on: root)
        addIFCSoil(on: root)
        addIFCCloth(on: root)
        addIFCBase(on: root)
        addIFCShadow(on: root)
        polishSoftBootTallBarnMossCrestMaterials(on: root)
    }

    private static func addIFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootTallBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFCStems(on root: SCNNode) {
        if root.childNode(withName: "htIFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootTallBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootTallBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFCBees(on root: SCNNode) {
        if root.childNode(withName: "htIFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootTallBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFCDew(on root: SCNNode) {
        if root.childNode(withName: "htIFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootTallBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootTallBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootTallBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFCStone(on root: SCNNode) {
        if root.childNode(withName: "htIFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootTallBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootTallBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootTallBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFCBase(on root: SCNNode) {
        if root.childNode(withName: "htIFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootTallBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootTallBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootTallBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
