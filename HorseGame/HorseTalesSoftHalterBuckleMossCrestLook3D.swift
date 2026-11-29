import SceneKit
import UIKit

/// Soft HT SoftHalterBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRPBlooms(on: root)
        addHRPStems(on: root)
        addHRPLeaves(on: root)
        addHRPBees(on: root)
        addHRPDew(on: root)
        addHRPGrass(on: root)
        addHRPButterfly(on: root)
        addHRPStone(on: root)
        addHRPSoil(on: root)
        addHRPCloth(on: root)
        addHRPBase(on: root)
        addHRPShadow(on: root)
        polishSoftHalterBuckleMossCrestMaterials(on: root)
    }

    private static func addHRPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRPStems(on root: SCNNode) {
        if root.childNode(withName: "htHRPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRPBees(on root: SCNNode) {
        if root.childNode(withName: "htHRPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRPDew(on root: SCNNode) {
        if root.childNode(withName: "htHRPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRPStone(on root: SCNNode) {
        if root.childNode(withName: "htHRPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRPBase(on root: SCNNode) {
        if root.childNode(withName: "htHRPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHalterBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
