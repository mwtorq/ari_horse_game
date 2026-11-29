import SceneKit
import UIKit

/// Soft HT SoftKoShinePolishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKoShinePolishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFFBlooms(on: root)
        addFFFStems(on: root)
        addFFFLeaves(on: root)
        addFFFBees(on: root)
        addFFFDew(on: root)
        addFFFGrass(on: root)
        addFFFButterfly(on: root)
        addFFFStone(on: root)
        addFFFSoil(on: root)
        addFFFCloth(on: root)
        addFFFBase(on: root)
        addFFFShadow(on: root)
        polishSoftKoShinePolishMossCrestMaterials(on: root)
    }

    private static func addFFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softKoShinePolishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFFStems(on root: SCNNode) {
        if root.childNode(withName: "htFFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softKoShinePolishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softKoShinePolishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFFBees(on root: SCNNode) {
        if root.childNode(withName: "htFFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softKoShinePolishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFFDew(on root: SCNNode) {
        if root.childNode(withName: "htFFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softKoShinePolishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softKoShinePolishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softKoShinePolishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFFStone(on root: SCNNode) {
        if root.childNode(withName: "htFFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softKoShinePolishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKoShinePolishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKoShinePolishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFFBase(on root: SCNNode) {
        if root.childNode(withName: "htFFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKoShinePolishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKoShinePolishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKoShinePolishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
