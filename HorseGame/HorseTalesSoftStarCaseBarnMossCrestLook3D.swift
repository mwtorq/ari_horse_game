import SceneKit
import UIKit

/// Soft HT SoftStarCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQSBlooms(on: root)
        addJQSStems(on: root)
        addJQSLeaves(on: root)
        addJQSBees(on: root)
        addJQSDew(on: root)
        addJQSGrass(on: root)
        addJQSButterfly(on: root)
        addJQSStone(on: root)
        addJQSSoil(on: root)
        addJQSCloth(on: root)
        addJQSBase(on: root)
        addJQSShadow(on: root)
        polishSoftStarCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQSStems(on root: SCNNode) {
        if root.childNode(withName: "htJQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQSBees(on root: SCNNode) {
        if root.childNode(withName: "htJQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQSDew(on root: SCNNode) {
        if root.childNode(withName: "htJQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQSStone(on root: SCNNode) {
        if root.childNode(withName: "htJQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQSBase(on root: SCNNode) {
        if root.childNode(withName: "htJQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
