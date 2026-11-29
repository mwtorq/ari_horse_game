import SceneKit
import UIKit

/// Soft HT SoftMudMatBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMudMatBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYSBlooms(on: root)
        addFYSStems(on: root)
        addFYSLeaves(on: root)
        addFYSBees(on: root)
        addFYSDew(on: root)
        addFYSGrass(on: root)
        addFYSButterfly(on: root)
        addFYSStone(on: root)
        addFYSSoil(on: root)
        addFYSCloth(on: root)
        addFYSBase(on: root)
        addFYSShadow(on: root)
        polishSoftMudMatBarnMossCrestMaterials(on: root)
    }

    private static func addFYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMudMatBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYSStems(on root: SCNNode) {
        if root.childNode(withName: "htFYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMudMatBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMudMatBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYSBees(on root: SCNNode) {
        if root.childNode(withName: "htFYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMudMatBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYSDew(on root: SCNNode) {
        if root.childNode(withName: "htFYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMudMatBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMudMatBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMudMatBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYSStone(on root: SCNNode) {
        if root.childNode(withName: "htFYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMudMatBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMudMatBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMudMatBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYSBase(on root: SCNNode) {
        if root.childNode(withName: "htFYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMudMatBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMudMatBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMudMatBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
