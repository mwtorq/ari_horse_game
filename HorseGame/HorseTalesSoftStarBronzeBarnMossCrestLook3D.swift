import SceneKit
import UIKit

/// Soft HT SoftStarBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPYBlooms(on: root)
        addJPYStems(on: root)
        addJPYLeaves(on: root)
        addJPYBees(on: root)
        addJPYDew(on: root)
        addJPYGrass(on: root)
        addJPYButterfly(on: root)
        addJPYStone(on: root)
        addJPYSoil(on: root)
        addJPYCloth(on: root)
        addJPYBase(on: root)
        addJPYShadow(on: root)
        polishSoftStarBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPYStems(on root: SCNNode) {
        if root.childNode(withName: "htJPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPYBees(on root: SCNNode) {
        if root.childNode(withName: "htJPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPYDew(on root: SCNNode) {
        if root.childNode(withName: "htJPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPYStone(on root: SCNNode) {
        if root.childNode(withName: "htJPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPYBase(on root: SCNNode) {
        if root.childNode(withName: "htJPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
