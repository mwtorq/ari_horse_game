import SceneKit
import UIKit

/// Soft HT SoftHotPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHotPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVCBlooms(on: root)
        addDVCStems(on: root)
        addDVCLeaves(on: root)
        addDVCBees(on: root)
        addDVCDew(on: root)
        addDVCGrass(on: root)
        addDVCButterfly(on: root)
        addDVCStone(on: root)
        addDVCSoil(on: root)
        addDVCCloth(on: root)
        addDVCBase(on: root)
        addDVCShadow(on: root)
        polishSoftHotPadMossCrestMaterials(on: root)
    }

    private static func addDVCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHotPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVCStems(on root: SCNNode) {
        if root.childNode(withName: "htDVCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHotPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHotPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVCBees(on root: SCNNode) {
        if root.childNode(withName: "htDVCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHotPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVCDew(on root: SCNNode) {
        if root.childNode(withName: "htDVCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHotPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHotPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHotPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVCStone(on root: SCNNode) {
        if root.childNode(withName: "htDVCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHotPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHotPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHotPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVCBase(on root: SCNNode) {
        if root.childNode(withName: "htDVCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHotPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHotPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHotPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
