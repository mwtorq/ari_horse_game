import SceneKit
import UIKit

/// Soft HT SoftTepinCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTepinCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTepBlooms(on: root)
        addTepStems(on: root)
        addTepLeaves(on: root)
        addTepBees(on: root)
        addTepDew(on: root)
        addTepGrass(on: root)
        addTepButterfly(on: root)
        addTepStone(on: root)
        addTepSoil(on: root)
        addTepCloth(on: root)
        addTepBase(on: root)
        addTepShadow(on: root)
        polishSoftTepinCrestMaterials(on: root)
    }

    private static func addTepBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTepBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTepinCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTepStems(on root: SCNNode) {
        if root.childNode(withName: "htTepStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTepinCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTepLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTepLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTepinCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTepBees(on root: SCNNode) {
        if root.childNode(withName: "htTepBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTepinCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTepDew(on root: SCNNode) {
        if root.childNode(withName: "htTepDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTepinCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTepGrass(on root: SCNNode) {
        if root.childNode(withName: "htTepGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTepinCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTepButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTepButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTepinCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTepStone(on root: SCNNode) {
        if root.childNode(withName: "htTepStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTepinCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTepSoil(on root: SCNNode) {
        if root.childNode(withName: "htTepSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTepinCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTepCloth(on root: SCNNode) {
        if root.childNode(withName: "htTepCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTepinCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTepBase(on root: SCNNode) {
        if root.childNode(withName: "htTepBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTepinCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTepShadow(on root: SCNNode) {
        if root.childNode(withName: "htTepShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTepShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTepinCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTepinCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
