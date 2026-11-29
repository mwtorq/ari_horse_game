import SceneKit
import UIKit

/// Soft HT SoftIvyWallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIvyWallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAcqBlooms(on: root)
        addAcqStems(on: root)
        addAcqLeaves(on: root)
        addAcqBees(on: root)
        addAcqDew(on: root)
        addAcqGrass(on: root)
        addAcqButterfly(on: root)
        addAcqStone(on: root)
        addAcqSoil(on: root)
        addAcqCloth(on: root)
        addAcqBase(on: root)
        addAcqShadow(on: root)
        polishSoftIvyWallMossCrestMaterials(on: root)
    }

    private static func addAcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIvyWallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAcqStems(on root: SCNNode) {
        if root.childNode(withName: "htAcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIvyWallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIvyWallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAcqBees(on root: SCNNode) {
        if root.childNode(withName: "htAcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIvyWallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAcqDew(on root: SCNNode) {
        if root.childNode(withName: "htAcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIvyWallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htAcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIvyWallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIvyWallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAcqStone(on root: SCNNode) {
        if root.childNode(withName: "htAcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIvyWallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htAcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIvyWallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htAcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIvyWallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAcqBase(on root: SCNNode) {
        if root.childNode(withName: "htAcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIvyWallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htAcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIvyWallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIvyWallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
