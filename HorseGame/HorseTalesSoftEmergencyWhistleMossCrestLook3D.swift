import SceneKit
import UIKit

/// Soft HT SoftEmergencyWhistleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmergencyWhistleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWPBlooms(on: root)
        addFWPStems(on: root)
        addFWPLeaves(on: root)
        addFWPBees(on: root)
        addFWPDew(on: root)
        addFWPGrass(on: root)
        addFWPButterfly(on: root)
        addFWPStone(on: root)
        addFWPSoil(on: root)
        addFWPCloth(on: root)
        addFWPBase(on: root)
        addFWPShadow(on: root)
        polishSoftEmergencyWhistleMossCrestMaterials(on: root)
    }

    private static func addFWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmergencyWhistleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWPStems(on root: SCNNode) {
        if root.childNode(withName: "htFWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmergencyWhistleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmergencyWhistleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWPBees(on root: SCNNode) {
        if root.childNode(withName: "htFWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmergencyWhistleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWPDew(on root: SCNNode) {
        if root.childNode(withName: "htFWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmergencyWhistleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmergencyWhistleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmergencyWhistleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWPStone(on root: SCNNode) {
        if root.childNode(withName: "htFWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmergencyWhistleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmergencyWhistleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmergencyWhistleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWPBase(on root: SCNNode) {
        if root.childNode(withName: "htFWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmergencyWhistleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmergencyWhistleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmergencyWhistleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
