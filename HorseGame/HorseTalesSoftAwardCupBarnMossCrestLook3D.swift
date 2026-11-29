import SceneKit
import UIKit

/// Soft HT SoftAwardCupBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardCupBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJATBlooms(on: root)
        addJATStems(on: root)
        addJATLeaves(on: root)
        addJATBees(on: root)
        addJATDew(on: root)
        addJATGrass(on: root)
        addJATButterfly(on: root)
        addJATStone(on: root)
        addJATSoil(on: root)
        addJATCloth(on: root)
        addJATBase(on: root)
        addJATShadow(on: root)
        polishSoftAwardCupBarnMossCrestMaterials(on: root)
    }

    private static func addJATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardCupBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJATStems(on root: SCNNode) {
        if root.childNode(withName: "htJATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardCupBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardCupBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJATBees(on root: SCNNode) {
        if root.childNode(withName: "htJATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardCupBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJATDew(on root: SCNNode) {
        if root.childNode(withName: "htJATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardCupBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJATGrass(on root: SCNNode) {
        if root.childNode(withName: "htJATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardCupBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardCupBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJATStone(on root: SCNNode) {
        if root.childNode(withName: "htJATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardCupBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJATSoil(on root: SCNNode) {
        if root.childNode(withName: "htJATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardCupBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJATCloth(on root: SCNNode) {
        if root.childNode(withName: "htJATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardCupBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJATBase(on root: SCNNode) {
        if root.childNode(withName: "htJATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardCupBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJATShadow(on root: SCNNode) {
        if root.childNode(withName: "htJATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJATShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardCupBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardCupBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
