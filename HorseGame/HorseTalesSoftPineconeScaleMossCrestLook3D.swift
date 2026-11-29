import SceneKit
import UIKit

/// Soft HT SoftPineconeScaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPineconeScaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGckBlooms(on: root)
        addGckStems(on: root)
        addGckLeaves(on: root)
        addGckBees(on: root)
        addGckDew(on: root)
        addGckGrass(on: root)
        addGckButterfly(on: root)
        addGckStone(on: root)
        addGckSoil(on: root)
        addGckCloth(on: root)
        addGckBase(on: root)
        addGckShadow(on: root)
        polishSoftPineconeScaleMossCrestMaterials(on: root)
    }

    private static func addGckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPineconeScaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGckStems(on root: SCNNode) {
        if root.childNode(withName: "htGckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPineconeScaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPineconeScaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGckBees(on root: SCNNode) {
        if root.childNode(withName: "htGckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPineconeScaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGckDew(on root: SCNNode) {
        if root.childNode(withName: "htGckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPineconeScaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGckGrass(on root: SCNNode) {
        if root.childNode(withName: "htGckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPineconeScaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPineconeScaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGckStone(on root: SCNNode) {
        if root.childNode(withName: "htGckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPineconeScaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGckSoil(on root: SCNNode) {
        if root.childNode(withName: "htGckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPineconeScaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGckCloth(on root: SCNNode) {
        if root.childNode(withName: "htGckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPineconeScaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGckBase(on root: SCNNode) {
        if root.childNode(withName: "htGckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPineconeScaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGckShadow(on root: SCNNode) {
        if root.childNode(withName: "htGckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGckShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPineconeScaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPineconeScaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
