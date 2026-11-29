import SceneKit
import UIKit

/// Soft HT SoftRosetteOrangeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteOrangeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRNBlooms(on: root)
        addIRNStems(on: root)
        addIRNLeaves(on: root)
        addIRNBees(on: root)
        addIRNDew(on: root)
        addIRNGrass(on: root)
        addIRNButterfly(on: root)
        addIRNStone(on: root)
        addIRNSoil(on: root)
        addIRNCloth(on: root)
        addIRNBase(on: root)
        addIRNShadow(on: root)
        polishSoftRosetteOrangeMossCrestMaterials(on: root)
    }

    private static func addIRNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteOrangeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRNStems(on root: SCNNode) {
        if root.childNode(withName: "htIRNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteOrangeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteOrangeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRNBees(on root: SCNNode) {
        if root.childNode(withName: "htIRNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteOrangeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRNDew(on root: SCNNode) {
        if root.childNode(withName: "htIRNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteOrangeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteOrangeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteOrangeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRNStone(on root: SCNNode) {
        if root.childNode(withName: "htIRNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteOrangeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteOrangeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteOrangeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRNBase(on root: SCNNode) {
        if root.childNode(withName: "htIRNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteOrangeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRosetteOrangeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteOrangeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
