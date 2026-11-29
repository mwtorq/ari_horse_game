import SceneKit
import UIKit

/// Soft HT SoftRollerBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPABlooms(on: root)
        addCPAStems(on: root)
        addCPALeaves(on: root)
        addCPABees(on: root)
        addCPADew(on: root)
        addCPAGrass(on: root)
        addCPAButterfly(on: root)
        addCPAStone(on: root)
        addCPASoil(on: root)
        addCPACloth(on: root)
        addCPABase(on: root)
        addCPAShadow(on: root)
        polishSoftRollerBuckleMossCrestMaterials(on: root)
    }

    private static func addCPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPAStems(on root: SCNNode) {
        if root.childNode(withName: "htCPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPABees(on root: SCNNode) {
        if root.childNode(withName: "htCPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPADew(on root: SCNNode) {
        if root.childNode(withName: "htCPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPAStone(on root: SCNNode) {
        if root.childNode(withName: "htCPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPASoil(on root: SCNNode) {
        if root.childNode(withName: "htCPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPACloth(on root: SCNNode) {
        if root.childNode(withName: "htCPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPABase(on root: SCNNode) {
        if root.childNode(withName: "htCPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
