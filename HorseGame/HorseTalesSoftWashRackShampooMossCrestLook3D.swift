import SceneKit
import UIKit

/// Soft HT SoftWashRackShampooMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackShampooMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGCBlooms(on: root)
        addHGCStems(on: root)
        addHGCLeaves(on: root)
        addHGCBees(on: root)
        addHGCDew(on: root)
        addHGCGrass(on: root)
        addHGCButterfly(on: root)
        addHGCStone(on: root)
        addHGCSoil(on: root)
        addHGCCloth(on: root)
        addHGCBase(on: root)
        addHGCShadow(on: root)
        polishSoftWashRackShampooMossCrestMaterials(on: root)
    }

    private static func addHGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackShampooMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGCStems(on root: SCNNode) {
        if root.childNode(withName: "htHGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackShampooMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackShampooMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGCBees(on root: SCNNode) {
        if root.childNode(withName: "htHGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackShampooMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGCDew(on root: SCNNode) {
        if root.childNode(withName: "htHGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackShampooMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackShampooMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackShampooMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGCStone(on root: SCNNode) {
        if root.childNode(withName: "htHGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackShampooMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackShampooMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackShampooMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGCBase(on root: SCNNode) {
        if root.childNode(withName: "htHGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackShampooMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackShampooMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackShampooMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
