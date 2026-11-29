import SceneKit
import UIKit

/// Soft HT SoftSledgeForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSledgeForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYPBlooms(on: root)
        addEYPStems(on: root)
        addEYPLeaves(on: root)
        addEYPBees(on: root)
        addEYPDew(on: root)
        addEYPGrass(on: root)
        addEYPButterfly(on: root)
        addEYPStone(on: root)
        addEYPSoil(on: root)
        addEYPCloth(on: root)
        addEYPBase(on: root)
        addEYPShadow(on: root)
        polishSoftSledgeForgeMossCrestMaterials(on: root)
    }

    private static func addEYPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSledgeForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYPStems(on root: SCNNode) {
        if root.childNode(withName: "htEYPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSledgeForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSledgeForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYPBees(on root: SCNNode) {
        if root.childNode(withName: "htEYPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSledgeForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYPDew(on root: SCNNode) {
        if root.childNode(withName: "htEYPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSledgeForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSledgeForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSledgeForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYPStone(on root: SCNNode) {
        if root.childNode(withName: "htEYPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSledgeForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSledgeForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSledgeForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYPBase(on root: SCNNode) {
        if root.childNode(withName: "htEYPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSledgeForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSledgeForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSledgeForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
