import SceneKit
import UIKit

/// Soft HT SoftBowlBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBowlBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFFBlooms(on: root)
        addDFFStems(on: root)
        addDFFLeaves(on: root)
        addDFFBees(on: root)
        addDFFDew(on: root)
        addDFFGrass(on: root)
        addDFFButterfly(on: root)
        addDFFStone(on: root)
        addDFFSoil(on: root)
        addDFFCloth(on: root)
        addDFFBase(on: root)
        addDFFShadow(on: root)
        polishSoftBowlBitMossCrestMaterials(on: root)
    }

    private static func addDFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBowlBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFFStems(on root: SCNNode) {
        if root.childNode(withName: "htDFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBowlBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBowlBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFFBees(on root: SCNNode) {
        if root.childNode(withName: "htDFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBowlBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFFDew(on root: SCNNode) {
        if root.childNode(withName: "htDFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBowlBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBowlBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBowlBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFFStone(on root: SCNNode) {
        if root.childNode(withName: "htDFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBowlBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBowlBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBowlBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFFBase(on root: SCNNode) {
        if root.childNode(withName: "htDFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBowlBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBowlBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBowlBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
