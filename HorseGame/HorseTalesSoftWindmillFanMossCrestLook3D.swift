import SceneKit
import UIKit

/// Soft HT SoftWindmillFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindmillFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNqeBlooms(on: root)
        addNqeStems(on: root)
        addNqeLeaves(on: root)
        addNqeBees(on: root)
        addNqeDew(on: root)
        addNqeGrass(on: root)
        addNqeButterfly(on: root)
        addNqeStone(on: root)
        addNqeSoil(on: root)
        addNqeCloth(on: root)
        addNqeBase(on: root)
        addNqeShadow(on: root)
        polishSoftWindmillFanMossCrestMaterials(on: root)
    }

    private static func addNqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindmillFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNqeStems(on root: SCNNode) {
        if root.childNode(withName: "htNqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindmillFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindmillFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNqeBees(on root: SCNNode) {
        if root.childNode(withName: "htNqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindmillFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNqeDew(on root: SCNNode) {
        if root.childNode(withName: "htNqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindmillFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htNqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindmillFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindmillFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNqeStone(on root: SCNNode) {
        if root.childNode(withName: "htNqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindmillFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htNqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWindmillFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htNqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWindmillFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNqeBase(on root: SCNNode) {
        if root.childNode(withName: "htNqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWindmillFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htNqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNqeShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWindmillFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindmillFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
