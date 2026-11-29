import SceneKit
import UIKit

/// Soft HT SoftStepBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStepBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDYBlooms(on: root)
        addDDYStems(on: root)
        addDDYLeaves(on: root)
        addDDYBees(on: root)
        addDDYDew(on: root)
        addDDYGrass(on: root)
        addDDYButterfly(on: root)
        addDDYStone(on: root)
        addDDYSoil(on: root)
        addDDYCloth(on: root)
        addDDYBase(on: root)
        addDDYShadow(on: root)
        polishSoftStepBitMossCrestMaterials(on: root)
    }

    private static func addDDYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStepBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDYStems(on root: SCNNode) {
        if root.childNode(withName: "htDDYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStepBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStepBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDYBees(on root: SCNNode) {
        if root.childNode(withName: "htDDYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStepBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDYDew(on root: SCNNode) {
        if root.childNode(withName: "htDDYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStepBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStepBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStepBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDYStone(on root: SCNNode) {
        if root.childNode(withName: "htDDYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStepBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStepBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStepBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDYBase(on root: SCNNode) {
        if root.childNode(withName: "htDDYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStepBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStepBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStepBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
