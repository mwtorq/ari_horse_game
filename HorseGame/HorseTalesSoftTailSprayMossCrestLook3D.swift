import SceneKit
import UIKit

/// Soft HT SoftTailSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBPBlooms(on: root)
        addBBPStems(on: root)
        addBBPLeaves(on: root)
        addBBPBees(on: root)
        addBBPDew(on: root)
        addBBPGrass(on: root)
        addBBPButterfly(on: root)
        addBBPStone(on: root)
        addBBPSoil(on: root)
        addBBPCloth(on: root)
        addBBPBase(on: root)
        addBBPShadow(on: root)
        polishSoftTailSprayMossCrestMaterials(on: root)
    }

    private static func addBBPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBPStems(on root: SCNNode) {
        if root.childNode(withName: "htBBPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBPBees(on root: SCNNode) {
        if root.childNode(withName: "htBBPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBPDew(on root: SCNNode) {
        if root.childNode(withName: "htBBPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBPStone(on root: SCNNode) {
        if root.childNode(withName: "htBBPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTailSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTailSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBPBase(on root: SCNNode) {
        if root.childNode(withName: "htBBPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTailSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBPShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTailSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
