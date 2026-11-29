import SceneKit
import UIKit

/// Soft HT SoftArbolCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArbolCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addArdBlooms(on: root)
        addArdStems(on: root)
        addArdLeaves(on: root)
        addArdBees(on: root)
        addArdDew(on: root)
        addArdGrass(on: root)
        addArdButterfly(on: root)
        addArdStone(on: root)
        addArdSoil(on: root)
        addArdCloth(on: root)
        addArdBase(on: root)
        addArdShadow(on: root)
        polishSoftArbolCrestMaterials(on: root)
    }

    private static func addArdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htArdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softArbolCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArdStems(on root: SCNNode) {
        if root.childNode(withName: "htArdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softArbolCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htArdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softArbolCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addArdBees(on root: SCNNode) {
        if root.childNode(withName: "htArdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softArbolCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArdDew(on root: SCNNode) {
        if root.childNode(withName: "htArdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softArbolCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addArdGrass(on root: SCNNode) {
        if root.childNode(withName: "htArdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softArbolCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addArdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htArdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softArbolCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArdStone(on root: SCNNode) {
        if root.childNode(withName: "htArdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softArbolCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArdSoil(on root: SCNNode) {
        if root.childNode(withName: "htArdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArbolCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArdCloth(on root: SCNNode) {
        if root.childNode(withName: "htArdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArbolCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArdBase(on root: SCNNode) {
        if root.childNode(withName: "htArdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArbolCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArdShadow(on root: SCNNode) {
        if root.childNode(withName: "htArdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArdShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArbolCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArbolCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
