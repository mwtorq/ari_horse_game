import SceneKit
import UIKit

/// Soft HT SoftBuckleTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOYBlooms(on: root)
        addKOYStems(on: root)
        addKOYLeaves(on: root)
        addKOYBees(on: root)
        addKOYDew(on: root)
        addKOYGrass(on: root)
        addKOYButterfly(on: root)
        addKOYStone(on: root)
        addKOYSoil(on: root)
        addKOYCloth(on: root)
        addKOYBase(on: root)
        addKOYShadow(on: root)
        polishSoftBuckleTagBarnMossCrestMaterials(on: root)
    }

    private static func addKOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOYStems(on root: SCNNode) {
        if root.childNode(withName: "htKOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOYBees(on root: SCNNode) {
        if root.childNode(withName: "htKOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOYDew(on root: SCNNode) {
        if root.childNode(withName: "htKOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOYStone(on root: SCNNode) {
        if root.childNode(withName: "htKOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOYBase(on root: SCNNode) {
        if root.childNode(withName: "htKOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBuckleTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
