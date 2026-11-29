import SceneKit
import UIKit

/// Soft HT SoftSaddlePadFeltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddlePadFeltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJYBlooms(on: root)
        addFJYStems(on: root)
        addFJYLeaves(on: root)
        addFJYBees(on: root)
        addFJYDew(on: root)
        addFJYGrass(on: root)
        addFJYButterfly(on: root)
        addFJYStone(on: root)
        addFJYSoil(on: root)
        addFJYCloth(on: root)
        addFJYBase(on: root)
        addFJYShadow(on: root)
        polishSoftSaddlePadFeltMossCrestMaterials(on: root)
    }

    private static func addFJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddlePadFeltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJYStems(on root: SCNNode) {
        if root.childNode(withName: "htFJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddlePadFeltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddlePadFeltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJYBees(on root: SCNNode) {
        if root.childNode(withName: "htFJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddlePadFeltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJYDew(on root: SCNNode) {
        if root.childNode(withName: "htFJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddlePadFeltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddlePadFeltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddlePadFeltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJYStone(on root: SCNNode) {
        if root.childNode(withName: "htFJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddlePadFeltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddlePadFeltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddlePadFeltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJYBase(on root: SCNNode) {
        if root.childNode(withName: "htFJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddlePadFeltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddlePadFeltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddlePadFeltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
