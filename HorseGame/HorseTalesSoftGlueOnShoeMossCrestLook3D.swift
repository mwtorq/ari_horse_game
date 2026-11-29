import SceneKit
import UIKit

/// Soft HT SoftGlueOnShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlueOnShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGCBlooms(on: root)
        addCGCStems(on: root)
        addCGCLeaves(on: root)
        addCGCBees(on: root)
        addCGCDew(on: root)
        addCGCGrass(on: root)
        addCGCButterfly(on: root)
        addCGCStone(on: root)
        addCGCSoil(on: root)
        addCGCCloth(on: root)
        addCGCBase(on: root)
        addCGCShadow(on: root)
        polishSoftGlueOnShoeMossCrestMaterials(on: root)
    }

    private static func addCGCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlueOnShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGCStems(on root: SCNNode) {
        if root.childNode(withName: "htCGCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlueOnShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlueOnShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGCBees(on root: SCNNode) {
        if root.childNode(withName: "htCGCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlueOnShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGCDew(on root: SCNNode) {
        if root.childNode(withName: "htCGCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlueOnShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlueOnShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlueOnShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGCStone(on root: SCNNode) {
        if root.childNode(withName: "htCGCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlueOnShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGlueOnShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGlueOnShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGCBase(on root: SCNNode) {
        if root.childNode(withName: "htCGCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGlueOnShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGlueOnShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlueOnShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
