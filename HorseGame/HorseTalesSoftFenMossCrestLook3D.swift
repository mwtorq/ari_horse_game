import SceneKit
import UIKit

/// Soft HT SoftFenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFepBlooms(on: root)
        addFepStems(on: root)
        addFepLeaves(on: root)
        addFepBees(on: root)
        addFepDew(on: root)
        addFepGrass(on: root)
        addFepButterfly(on: root)
        addFepStone(on: root)
        addFepSoil(on: root)
        addFepCloth(on: root)
        addFepBase(on: root)
        addFepShadow(on: root)
        polishSoftFenMossCrestMaterials(on: root)
    }

    private static func addFepBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFepBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFepStems(on root: SCNNode) {
        if root.childNode(withName: "htFepStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFepLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFepLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFepBees(on root: SCNNode) {
        if root.childNode(withName: "htFepBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFepDew(on root: SCNNode) {
        if root.childNode(withName: "htFepDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFepGrass(on root: SCNNode) {
        if root.childNode(withName: "htFepGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFepButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFepButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFepStone(on root: SCNNode) {
        if root.childNode(withName: "htFepStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFepSoil(on root: SCNNode) {
        if root.childNode(withName: "htFepSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFepCloth(on root: SCNNode) {
        if root.childNode(withName: "htFepCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFepBase(on root: SCNNode) {
        if root.childNode(withName: "htFepBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFepShadow(on root: SCNNode) {
        if root.childNode(withName: "htFepShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFepShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
