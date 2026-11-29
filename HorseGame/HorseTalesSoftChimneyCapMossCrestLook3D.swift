import SceneKit
import UIKit

/// Soft HT SoftChimneyCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChimneyCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVqeBlooms(on: root)
        addVqeStems(on: root)
        addVqeLeaves(on: root)
        addVqeBees(on: root)
        addVqeDew(on: root)
        addVqeGrass(on: root)
        addVqeButterfly(on: root)
        addVqeStone(on: root)
        addVqeSoil(on: root)
        addVqeCloth(on: root)
        addVqeBase(on: root)
        addVqeShadow(on: root)
        polishSoftChimneyCapMossCrestMaterials(on: root)
    }

    private static func addVqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChimneyCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVqeStems(on root: SCNNode) {
        if root.childNode(withName: "htVqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChimneyCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChimneyCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVqeBees(on root: SCNNode) {
        if root.childNode(withName: "htVqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChimneyCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVqeDew(on root: SCNNode) {
        if root.childNode(withName: "htVqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChimneyCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htVqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChimneyCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChimneyCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVqeStone(on root: SCNNode) {
        if root.childNode(withName: "htVqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChimneyCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htVqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChimneyCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htVqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChimneyCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVqeBase(on root: SCNNode) {
        if root.childNode(withName: "htVqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChimneyCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htVqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqeShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChimneyCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChimneyCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
