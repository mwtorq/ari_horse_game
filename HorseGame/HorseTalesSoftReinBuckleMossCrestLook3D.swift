import SceneKit
import UIKit

/// Soft HT SoftReinBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTYBlooms(on: root)
        addHTYStems(on: root)
        addHTYLeaves(on: root)
        addHTYBees(on: root)
        addHTYDew(on: root)
        addHTYGrass(on: root)
        addHTYButterfly(on: root)
        addHTYStone(on: root)
        addHTYSoil(on: root)
        addHTYCloth(on: root)
        addHTYBase(on: root)
        addHTYShadow(on: root)
        polishSoftReinBuckleMossCrestMaterials(on: root)
    }

    private static func addHTYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTYStems(on root: SCNNode) {
        if root.childNode(withName: "htHTYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTYBees(on root: SCNNode) {
        if root.childNode(withName: "htHTYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTYDew(on root: SCNNode) {
        if root.childNode(withName: "htHTYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTYStone(on root: SCNNode) {
        if root.childNode(withName: "htHTYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTYBase(on root: SCNNode) {
        if root.childNode(withName: "htHTYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
