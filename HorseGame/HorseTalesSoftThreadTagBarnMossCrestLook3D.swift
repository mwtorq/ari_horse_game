import SceneKit
import UIKit

/// Soft HT SoftThreadTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYYBlooms(on: root)
        addJYYStems(on: root)
        addJYYLeaves(on: root)
        addJYYBees(on: root)
        addJYYDew(on: root)
        addJYYGrass(on: root)
        addJYYButterfly(on: root)
        addJYYStone(on: root)
        addJYYSoil(on: root)
        addJYYCloth(on: root)
        addJYYBase(on: root)
        addJYYShadow(on: root)
        polishSoftThreadTagBarnMossCrestMaterials(on: root)
    }

    private static func addJYYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYYStems(on root: SCNNode) {
        if root.childNode(withName: "htJYYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYYBees(on root: SCNNode) {
        if root.childNode(withName: "htJYYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYYDew(on root: SCNNode) {
        if root.childNode(withName: "htJYYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYYStone(on root: SCNNode) {
        if root.childNode(withName: "htJYYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYYBase(on root: SCNNode) {
        if root.childNode(withName: "htJYYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreadTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
