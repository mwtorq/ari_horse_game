import SceneKit
import UIKit

/// Soft HT SoftCabbageWhiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCabbageWhiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTneBlooms(on: root)
        addTneStems(on: root)
        addTneLeaves(on: root)
        addTneBees(on: root)
        addTneDew(on: root)
        addTneGrass(on: root)
        addTneButterfly(on: root)
        addTneStone(on: root)
        addTneSoil(on: root)
        addTneCloth(on: root)
        addTneBase(on: root)
        addTneShadow(on: root)
        polishSoftCabbageWhiteMossCrestMaterials(on: root)
    }

    private static func addTneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCabbageWhiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTneStems(on root: SCNNode) {
        if root.childNode(withName: "htTneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCabbageWhiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCabbageWhiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTneBees(on root: SCNNode) {
        if root.childNode(withName: "htTneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCabbageWhiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTneDew(on root: SCNNode) {
        if root.childNode(withName: "htTneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCabbageWhiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTneGrass(on root: SCNNode) {
        if root.childNode(withName: "htTneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCabbageWhiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCabbageWhiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTneStone(on root: SCNNode) {
        if root.childNode(withName: "htTneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCabbageWhiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTneSoil(on root: SCNNode) {
        if root.childNode(withName: "htTneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCabbageWhiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTneCloth(on root: SCNNode) {
        if root.childNode(withName: "htTneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCabbageWhiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTneBase(on root: SCNNode) {
        if root.childNode(withName: "htTneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCabbageWhiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTneShadow(on root: SCNNode) {
        if root.childNode(withName: "htTneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTneShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCabbageWhiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCabbageWhiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
