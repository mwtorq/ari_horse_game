import SceneKit
import UIKit

/// Soft HT SoftMartingaleTagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleTagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYCBlooms(on: root)
        addHYCStems(on: root)
        addHYCLeaves(on: root)
        addHYCBees(on: root)
        addHYCDew(on: root)
        addHYCGrass(on: root)
        addHYCButterfly(on: root)
        addHYCStone(on: root)
        addHYCSoil(on: root)
        addHYCCloth(on: root)
        addHYCBase(on: root)
        addHYCShadow(on: root)
        polishSoftMartingaleTagMossCrestMaterials(on: root)
    }

    private static func addHYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleTagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYCStems(on root: SCNNode) {
        if root.childNode(withName: "htHYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleTagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleTagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYCBees(on root: SCNNode) {
        if root.childNode(withName: "htHYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleTagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYCDew(on root: SCNNode) {
        if root.childNode(withName: "htHYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleTagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleTagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleTagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYCStone(on root: SCNNode) {
        if root.childNode(withName: "htHYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleTagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleTagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleTagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYCBase(on root: SCNNode) {
        if root.childNode(withName: "htHYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleTagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleTagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleTagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
