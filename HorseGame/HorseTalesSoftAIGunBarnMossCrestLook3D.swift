import SceneKit
import UIKit

/// Soft HT SoftAIGunBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAIGunBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFFBlooms(on: root)
        addGFFStems(on: root)
        addGFFLeaves(on: root)
        addGFFBees(on: root)
        addGFFDew(on: root)
        addGFFGrass(on: root)
        addGFFButterfly(on: root)
        addGFFStone(on: root)
        addGFFSoil(on: root)
        addGFFCloth(on: root)
        addGFFBase(on: root)
        addGFFShadow(on: root)
        polishSoftAIGunBarnMossCrestMaterials(on: root)
    }

    private static func addGFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAIGunBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFFStems(on root: SCNNode) {
        if root.childNode(withName: "htGFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAIGunBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAIGunBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFFBees(on root: SCNNode) {
        if root.childNode(withName: "htGFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAIGunBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFFDew(on root: SCNNode) {
        if root.childNode(withName: "htGFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAIGunBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAIGunBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAIGunBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFFStone(on root: SCNNode) {
        if root.childNode(withName: "htGFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAIGunBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAIGunBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAIGunBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFFBase(on root: SCNNode) {
        if root.childNode(withName: "htGFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAIGunBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAIGunBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAIGunBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
