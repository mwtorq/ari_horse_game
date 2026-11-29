import SceneKit
import UIKit

/// Soft HT SoftOlivineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOlivineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addImwBlooms(on: root)
        addImwStems(on: root)
        addImwLeaves(on: root)
        addImwBees(on: root)
        addImwDew(on: root)
        addImwGrass(on: root)
        addImwButterfly(on: root)
        addImwStone(on: root)
        addImwSoil(on: root)
        addImwCloth(on: root)
        addImwBase(on: root)
        addImwShadow(on: root)
        polishSoftOlivineMossCrestMaterials(on: root)
    }

    private static func addImwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htImwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOlivineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImwStems(on root: SCNNode) {
        if root.childNode(withName: "htImwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOlivineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htImwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOlivineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addImwBees(on root: SCNNode) {
        if root.childNode(withName: "htImwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOlivineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImwDew(on root: SCNNode) {
        if root.childNode(withName: "htImwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOlivineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addImwGrass(on root: SCNNode) {
        if root.childNode(withName: "htImwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOlivineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addImwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htImwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOlivineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImwStone(on root: SCNNode) {
        if root.childNode(withName: "htImwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOlivineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImwSoil(on root: SCNNode) {
        if root.childNode(withName: "htImwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOlivineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImwCloth(on root: SCNNode) {
        if root.childNode(withName: "htImwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOlivineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImwBase(on root: SCNNode) {
        if root.childNode(withName: "htImwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOlivineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImwShadow(on root: SCNNode) {
        if root.childNode(withName: "htImwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOlivineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOlivineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
