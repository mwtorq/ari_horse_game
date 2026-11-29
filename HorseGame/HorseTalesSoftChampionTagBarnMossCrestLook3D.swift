import SceneKit
import UIKit

/// Soft HT SoftChampionTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBOBlooms(on: root)
        addJBOStems(on: root)
        addJBOLeaves(on: root)
        addJBOBees(on: root)
        addJBODew(on: root)
        addJBOGrass(on: root)
        addJBOButterfly(on: root)
        addJBOStone(on: root)
        addJBOSoil(on: root)
        addJBOCloth(on: root)
        addJBOBase(on: root)
        addJBOShadow(on: root)
        polishSoftChampionTagBarnMossCrestMaterials(on: root)
    }

    private static func addJBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBOStems(on root: SCNNode) {
        if root.childNode(withName: "htJBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBOBees(on root: SCNNode) {
        if root.childNode(withName: "htJBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBODew(on root: SCNNode) {
        if root.childNode(withName: "htJBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBOStone(on root: SCNNode) {
        if root.childNode(withName: "htJBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBOBase(on root: SCNNode) {
        if root.childNode(withName: "htJBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChampionTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
