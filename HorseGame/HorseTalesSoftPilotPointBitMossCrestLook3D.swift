import SceneKit
import UIKit

/// Soft HT SoftPilotPointBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPilotPointBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEPBlooms(on: root)
        addEEPStems(on: root)
        addEEPLeaves(on: root)
        addEEPBees(on: root)
        addEEPDew(on: root)
        addEEPGrass(on: root)
        addEEPButterfly(on: root)
        addEEPStone(on: root)
        addEEPSoil(on: root)
        addEEPCloth(on: root)
        addEEPBase(on: root)
        addEEPShadow(on: root)
        polishSoftPilotPointBitMossCrestMaterials(on: root)
    }

    private static func addEEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPilotPointBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEPStems(on root: SCNNode) {
        if root.childNode(withName: "htEEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPilotPointBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPilotPointBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEPBees(on root: SCNNode) {
        if root.childNode(withName: "htEEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPilotPointBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEPDew(on root: SCNNode) {
        if root.childNode(withName: "htEEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPilotPointBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPilotPointBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPilotPointBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEPStone(on root: SCNNode) {
        if root.childNode(withName: "htEEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPilotPointBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPilotPointBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPilotPointBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEPBase(on root: SCNNode) {
        if root.childNode(withName: "htEEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPilotPointBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPilotPointBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPilotPointBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
