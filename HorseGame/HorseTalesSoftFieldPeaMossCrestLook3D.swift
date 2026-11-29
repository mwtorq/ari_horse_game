import SceneKit
import UIKit

/// Soft HT SoftFieldPeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFieldPeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABTBlooms(on: root)
        addABTStems(on: root)
        addABTLeaves(on: root)
        addABTBees(on: root)
        addABTDew(on: root)
        addABTGrass(on: root)
        addABTButterfly(on: root)
        addABTStone(on: root)
        addABTSoil(on: root)
        addABTCloth(on: root)
        addABTBase(on: root)
        addABTShadow(on: root)
        polishSoftFieldPeaMossCrestMaterials(on: root)
    }

    private static func addABTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFieldPeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABTStems(on root: SCNNode) {
        if root.childNode(withName: "htABTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFieldPeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFieldPeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABTBees(on root: SCNNode) {
        if root.childNode(withName: "htABTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFieldPeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABTDew(on root: SCNNode) {
        if root.childNode(withName: "htABTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFieldPeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABTGrass(on root: SCNNode) {
        if root.childNode(withName: "htABTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFieldPeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFieldPeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABTStone(on root: SCNNode) {
        if root.childNode(withName: "htABTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFieldPeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABTSoil(on root: SCNNode) {
        if root.childNode(withName: "htABTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFieldPeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABTCloth(on root: SCNNode) {
        if root.childNode(withName: "htABTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFieldPeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABTBase(on root: SCNNode) {
        if root.childNode(withName: "htABTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFieldPeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABTShadow(on root: SCNNode) {
        if root.childNode(withName: "htABTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABTShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFieldPeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFieldPeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
