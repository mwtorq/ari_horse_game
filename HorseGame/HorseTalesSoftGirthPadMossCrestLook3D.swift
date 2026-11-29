import SceneKit
import UIKit

/// Soft HT SoftGirthPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWCBlooms(on: root)
        addHWCStems(on: root)
        addHWCLeaves(on: root)
        addHWCBees(on: root)
        addHWCDew(on: root)
        addHWCGrass(on: root)
        addHWCButterfly(on: root)
        addHWCStone(on: root)
        addHWCSoil(on: root)
        addHWCCloth(on: root)
        addHWCBase(on: root)
        addHWCShadow(on: root)
        polishSoftGirthPadMossCrestMaterials(on: root)
    }

    private static func addHWCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWCStems(on root: SCNNode) {
        if root.childNode(withName: "htHWCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWCBees(on root: SCNNode) {
        if root.childNode(withName: "htHWCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWCDew(on root: SCNNode) {
        if root.childNode(withName: "htHWCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWCStone(on root: SCNNode) {
        if root.childNode(withName: "htHWCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWCBase(on root: SCNNode) {
        if root.childNode(withName: "htHWCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
