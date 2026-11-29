import SceneKit
import UIKit

/// Soft HT SoftShaftCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGSBlooms(on: root)
        addKGSStems(on: root)
        addKGSLeaves(on: root)
        addKGSBees(on: root)
        addKGSDew(on: root)
        addKGSGrass(on: root)
        addKGSButterfly(on: root)
        addKGSStone(on: root)
        addKGSSoil(on: root)
        addKGSCloth(on: root)
        addKGSBase(on: root)
        addKGSShadow(on: root)
        polishSoftShaftCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGSStems(on root: SCNNode) {
        if root.childNode(withName: "htKGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGSBees(on root: SCNNode) {
        if root.childNode(withName: "htKGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGSDew(on root: SCNNode) {
        if root.childNode(withName: "htKGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGSStone(on root: SCNNode) {
        if root.childNode(withName: "htKGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGSBase(on root: SCNNode) {
        if root.childNode(withName: "htKGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaftCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
