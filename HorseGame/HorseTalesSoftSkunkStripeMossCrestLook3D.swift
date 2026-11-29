import SceneKit
import UIKit

/// Soft HT SoftSkunkStripeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkunkStripeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYfpBlooms(on: root)
        addYfpStems(on: root)
        addYfpLeaves(on: root)
        addYfpBees(on: root)
        addYfpDew(on: root)
        addYfpGrass(on: root)
        addYfpButterfly(on: root)
        addYfpStone(on: root)
        addYfpSoil(on: root)
        addYfpCloth(on: root)
        addYfpBase(on: root)
        addYfpShadow(on: root)
        polishSoftSkunkStripeMossCrestMaterials(on: root)
    }

    private static func addYfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkunkStripeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYfpStems(on root: SCNNode) {
        if root.childNode(withName: "htYfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkunkStripeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkunkStripeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYfpBees(on root: SCNNode) {
        if root.childNode(withName: "htYfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkunkStripeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYfpDew(on root: SCNNode) {
        if root.childNode(withName: "htYfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkunkStripeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htYfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkunkStripeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkunkStripeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYfpStone(on root: SCNNode) {
        if root.childNode(withName: "htYfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkunkStripeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htYfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSkunkStripeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htYfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSkunkStripeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYfpBase(on root: SCNNode) {
        if root.childNode(withName: "htYfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSkunkStripeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htYfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfpShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSkunkStripeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkunkStripeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
