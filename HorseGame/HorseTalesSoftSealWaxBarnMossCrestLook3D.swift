import SceneKit
import UIKit

/// Soft HT SoftSealWaxBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealWaxBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKPBlooms(on: root)
        addJKPStems(on: root)
        addJKPLeaves(on: root)
        addJKPBees(on: root)
        addJKPDew(on: root)
        addJKPGrass(on: root)
        addJKPButterfly(on: root)
        addJKPStone(on: root)
        addJKPSoil(on: root)
        addJKPCloth(on: root)
        addJKPBase(on: root)
        addJKPShadow(on: root)
        polishSoftSealWaxBarnMossCrestMaterials(on: root)
    }

    private static func addJKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealWaxBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKPStems(on root: SCNNode) {
        if root.childNode(withName: "htJKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealWaxBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealWaxBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKPBees(on root: SCNNode) {
        if root.childNode(withName: "htJKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealWaxBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKPDew(on root: SCNNode) {
        if root.childNode(withName: "htJKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealWaxBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealWaxBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealWaxBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKPStone(on root: SCNNode) {
        if root.childNode(withName: "htJKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealWaxBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealWaxBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealWaxBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKPBase(on root: SCNNode) {
        if root.childNode(withName: "htJKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealWaxBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSealWaxBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealWaxBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
