import SceneKit
import UIKit

/// Soft HT SoftOralDoseSyringeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOralDoseSyringeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMSBlooms(on: root)
        addCMSStems(on: root)
        addCMSLeaves(on: root)
        addCMSBees(on: root)
        addCMSDew(on: root)
        addCMSGrass(on: root)
        addCMSButterfly(on: root)
        addCMSStone(on: root)
        addCMSSoil(on: root)
        addCMSCloth(on: root)
        addCMSBase(on: root)
        addCMSShadow(on: root)
        polishSoftOralDoseSyringeMossCrestMaterials(on: root)
    }

    private static func addCMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOralDoseSyringeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMSStems(on root: SCNNode) {
        if root.childNode(withName: "htCMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOralDoseSyringeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOralDoseSyringeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMSBees(on root: SCNNode) {
        if root.childNode(withName: "htCMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOralDoseSyringeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMSDew(on root: SCNNode) {
        if root.childNode(withName: "htCMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOralDoseSyringeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOralDoseSyringeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOralDoseSyringeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMSStone(on root: SCNNode) {
        if root.childNode(withName: "htCMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOralDoseSyringeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOralDoseSyringeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOralDoseSyringeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMSBase(on root: SCNNode) {
        if root.childNode(withName: "htCMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOralDoseSyringeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOralDoseSyringeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOralDoseSyringeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
