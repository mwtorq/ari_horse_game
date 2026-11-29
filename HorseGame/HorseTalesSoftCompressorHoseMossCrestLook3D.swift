import SceneKit
import UIKit

/// Soft HT SoftCompressorHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompressorHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHYBlooms(on: root)
        addDHYStems(on: root)
        addDHYLeaves(on: root)
        addDHYBees(on: root)
        addDHYDew(on: root)
        addDHYGrass(on: root)
        addDHYButterfly(on: root)
        addDHYStone(on: root)
        addDHYSoil(on: root)
        addDHYCloth(on: root)
        addDHYBase(on: root)
        addDHYShadow(on: root)
        polishSoftCompressorHoseMossCrestMaterials(on: root)
    }

    private static func addDHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompressorHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHYStems(on root: SCNNode) {
        if root.childNode(withName: "htDHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompressorHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompressorHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHYBees(on root: SCNNode) {
        if root.childNode(withName: "htDHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompressorHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHYDew(on root: SCNNode) {
        if root.childNode(withName: "htDHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompressorHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompressorHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompressorHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHYStone(on root: SCNNode) {
        if root.childNode(withName: "htDHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompressorHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompressorHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompressorHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHYBase(on root: SCNNode) {
        if root.childNode(withName: "htDHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompressorHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompressorHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompressorHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
