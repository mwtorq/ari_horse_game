import SceneKit
import UIKit

/// Soft HT SoftFarrierNailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierNailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMYBlooms(on: root)
        addHMYStems(on: root)
        addHMYLeaves(on: root)
        addHMYBees(on: root)
        addHMYDew(on: root)
        addHMYGrass(on: root)
        addHMYButterfly(on: root)
        addHMYStone(on: root)
        addHMYSoil(on: root)
        addHMYCloth(on: root)
        addHMYBase(on: root)
        addHMYShadow(on: root)
        polishSoftFarrierNailMossCrestMaterials(on: root)
    }

    private static func addHMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierNailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMYStems(on root: SCNNode) {
        if root.childNode(withName: "htHMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierNailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierNailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMYBees(on root: SCNNode) {
        if root.childNode(withName: "htHMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierNailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMYDew(on root: SCNNode) {
        if root.childNode(withName: "htHMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierNailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierNailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierNailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMYStone(on root: SCNNode) {
        if root.childNode(withName: "htHMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierNailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierNailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierNailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMYBase(on root: SCNNode) {
        if root.childNode(withName: "htHMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierNailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierNailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierNailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
