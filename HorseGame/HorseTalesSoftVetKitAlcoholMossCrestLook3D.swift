import SceneKit
import UIKit

/// Soft HT SoftVetKitAlcoholMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitAlcoholMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLSBlooms(on: root)
        addHLSStems(on: root)
        addHLSLeaves(on: root)
        addHLSBees(on: root)
        addHLSDew(on: root)
        addHLSGrass(on: root)
        addHLSButterfly(on: root)
        addHLSStone(on: root)
        addHLSSoil(on: root)
        addHLSCloth(on: root)
        addHLSBase(on: root)
        addHLSShadow(on: root)
        polishSoftVetKitAlcoholMossCrestMaterials(on: root)
    }

    private static func addHLSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitAlcoholMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLSStems(on root: SCNNode) {
        if root.childNode(withName: "htHLSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitAlcoholMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitAlcoholMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLSBees(on root: SCNNode) {
        if root.childNode(withName: "htHLSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitAlcoholMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLSDew(on root: SCNNode) {
        if root.childNode(withName: "htHLSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitAlcoholMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitAlcoholMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitAlcoholMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLSStone(on root: SCNNode) {
        if root.childNode(withName: "htHLSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitAlcoholMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitAlcoholMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitAlcoholMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLSBase(on root: SCNNode) {
        if root.childNode(withName: "htHLSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitAlcoholMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitAlcoholMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitAlcoholMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
