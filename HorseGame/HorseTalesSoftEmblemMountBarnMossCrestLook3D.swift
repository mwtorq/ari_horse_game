import SceneKit
import UIKit

/// Soft HT SoftEmblemMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUNBlooms(on: root)
        addJUNStems(on: root)
        addJUNLeaves(on: root)
        addJUNBees(on: root)
        addJUNDew(on: root)
        addJUNGrass(on: root)
        addJUNButterfly(on: root)
        addJUNStone(on: root)
        addJUNSoil(on: root)
        addJUNCloth(on: root)
        addJUNBase(on: root)
        addJUNShadow(on: root)
        polishSoftEmblemMountBarnMossCrestMaterials(on: root)
    }

    private static func addJUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUNStems(on root: SCNNode) {
        if root.childNode(withName: "htJUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUNBees(on root: SCNNode) {
        if root.childNode(withName: "htJUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUNDew(on root: SCNNode) {
        if root.childNode(withName: "htJUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUNStone(on root: SCNNode) {
        if root.childNode(withName: "htJUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUNBase(on root: SCNNode) {
        if root.childNode(withName: "htJUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
